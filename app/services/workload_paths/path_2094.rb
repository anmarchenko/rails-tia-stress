# frozen_string_literal: true

module WorkloadPaths
  class Path2094
    INDEX = 2094
    MODEL_OFFSETS = [49, 87, 111, 85, 98, 92, 76, 126, 166, 73, 10, 93].freeze
    SALT = 55597
    SHIFT = 12
    WINDOW = 3
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2094-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
