# frozen_string_literal: true

module WorkloadPaths
  class Path1900
    INDEX = 1900
    MODEL_OFFSETS = [182, 99, 42, 32, 195, 121, 153, 192, 56, 161].freeze
    SALT = 70133
    SHIFT = 22
    WINDOW = 4
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1900-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
