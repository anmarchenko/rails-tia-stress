# frozen_string_literal: true

module WorkloadPaths
  class Path3412
    INDEX = 3412
    MODEL_OFFSETS = [82, 58, 11, 168, 61, 116, 32, 188, 196, 44].freeze
    SALT = 58446
    SHIFT = 14
    WINDOW = 2
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3412-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
