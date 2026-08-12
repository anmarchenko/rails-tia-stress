# frozen_string_literal: true

module WorkloadPaths
  class Path6963
    INDEX = 6963
    MODEL_OFFSETS = [103, 162, 151, 48, 20, 44, 51, 67, 187, 97, 149, 37].freeze
    SALT = 19209
    SHIFT = 13
    WINDOW = 5
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6963-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
