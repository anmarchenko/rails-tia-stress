# frozen_string_literal: true

module WorkloadPaths
  class Path2437
    INDEX = 2437
    MODEL_OFFSETS = [72, 36, 87, 2, 107, 106, 95, 101, 170, 45, 183].freeze
    SALT = 96222
    SHIFT = 9
    WINDOW = 5
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2437-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
