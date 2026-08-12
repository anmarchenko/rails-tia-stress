# frozen_string_literal: true

module WorkloadPaths
  class Path2891
    INDEX = 2891
    MODEL_OFFSETS = [12, 1, 10, 166, 37, 90, 154, 129, 38, 100].freeze
    SALT = 45798
    SHIFT = 6
    WINDOW = 2
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2891-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
