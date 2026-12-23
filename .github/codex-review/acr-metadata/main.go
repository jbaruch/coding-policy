// acr-metadata projects the review authority fields of one ACR manifest from
// stdin to JSON. Its input is a Git blob supplied by the fleet context reader.
package main

import (
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"os"
	"unicode/utf8"

	"go.yaml.in/yaml/v4"
)

type metadata struct {
	Name       string   `json:"name"`
	Repository string   `json:"repository"`
	Rules      []string `json:"rules"`
}

// Only these base declaration fields can select an installation. Holds, path
// overrides and future dependency options must not silently change its meaning.
type declaration struct {
	Source    string               `yaml:"source" json:"source"`
	Requested string               `yaml:"requested" json:"requested"`
	Extra     map[string]yaml.Node `yaml:",inline" json:"-"`
	Plain     bool                 `yaml:"-" json:"plain"`
}

func dependencies(input io.Reader) (any, error) {
	var project struct {
		SchemaVersion int           `yaml:"schemaVersion"`
		Dependencies  []declaration `yaml:"dependencies"`
	}
	if err := decode(input, &project); err != nil {
		return nil, err
	}
	// Project versions supported by the pinned CLI.
	if project.SchemaVersion < 1 || project.SchemaVersion > 6 {
		return nil, errors.New("unsupported agents.yaml schemaVersion")
	}
	for i := range project.Dependencies {
		project.Dependencies[i].Plain = len(project.Dependencies[i].Extra) == 0
	}
	return project.Dependencies, nil
}

// Package versions 2 and 3 add only fields this decoder does not read.
func packageSchema(version int) bool {
	return version >= 1 && version <= 3
}

func centralStamp(input io.Reader) (any, error) {
	var stamp struct {
		SchemaVersion int    `yaml:"schemaVersion" json:"-"`
		Name          string `yaml:"name" json:"name"`
		Version       string `yaml:"version" json:"version"`
	}
	if err := decode(input, &stamp); err != nil {
		return nil, err
	}
	if !packageSchema(stamp.SchemaVersion) {
		return nil, errors.New("declare schemaVersion: 1, 2 or 3")
	}
	return stamp, nil
}

func project(input io.Reader) (metadata, error) {
	var manifest struct {
		SchemaVersion int    `yaml:"schemaVersion"`
		Name          string `yaml:"name"`
		Source        struct {
			Repository string `yaml:"repository"`
		} `yaml:"source"`
		Artifacts yaml.Node `yaml:"artifacts"`
	}

	if err := decode(input, &manifest); err != nil {
		return metadata{}, err
	}
	if !packageSchema(manifest.SchemaVersion) {
		return metadata{}, errors.New("declare schemaVersion: 1, 2 or 3")
	}

	result := metadata{Name: manifest.Name, Repository: manifest.Source.Repository, Rules: []string{}}
	if !utf8.ValidString(result.Name) || !utf8.ValidString(result.Repository) {
		return metadata{}, errors.New("use valid UTF-8 in name and source.repository")
	}
	if manifest.Artifacts.IsZero() {
		return result, nil
	}

	// Nodes distinguish missing fields from explicit null, including aliases and merges.
	var artifacts *struct {
		Rules yaml.Node `yaml:"rules"`
	}
	if err := manifest.Artifacts.Decode(&artifacts); err != nil || artifacts == nil {
		return metadata{}, errors.New("ACR artifacts must be a mapping; repair the plugin manifest")
	}
	if artifacts.Rules.IsZero() {
		return result, nil
	}

	// Pointer entries retain nulls so they cannot silently vanish from the sequence.
	var entries []*struct {
		Path string `yaml:"path"`
	}
	if err := artifacts.Rules.Decode(&entries); err != nil || entries == nil {
		return metadata{}, errors.New("declare ACR rules as a list of artifacts with paths")
	}
	for _, entry := range entries {
		if entry == nil {
			return metadata{}, errors.New("declare ACR rules as a list of artifacts with paths")
		}
		if !utf8.ValidString(entry.Path) {
			return metadata{}, errors.New("use valid UTF-8 in ACR rule paths")
		}
		result.Rules = append(result.Rules, entry.Path)
	}
	return result, nil
}

func decode(input io.Reader, record any) error {
	decoder := yaml.NewDecoder(input)
	// Do not pass syntax errors through to logs. They can quote the manifest.
	if err := decoder.Decode(record); err != nil {
		return errors.New("repair the YAML declaration")
	}
	var extra yaml.Node
	if err := decoder.Decode(&extra); err != io.EOF {
		return errors.New("provide exactly one YAML document")
	}
	return nil
}

func main() {
	var result any
	var err error
	switch {
	case len(os.Args) == 1:
		result, err = project(os.Stdin)
	case len(os.Args) == 2 && os.Args[1] == "dependencies":
		result, err = dependencies(os.Stdin)
	case len(os.Args) == 2 && os.Args[1] == "central-stamp":
		result, err = centralStamp(os.Stdin)
	default:
		err = errors.New("supply a manifest on stdin, select dependencies for agents.yaml, or select central-stamp for mandatory Coding Policy")
	}
	if err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(2)
	}
	if err := json.NewEncoder(os.Stdout).Encode(result); err != nil {
		fmt.Fprintln(os.Stderr, "could not write ACR metadata JSON; check the output stream")
		os.Exit(1)
	}
}
