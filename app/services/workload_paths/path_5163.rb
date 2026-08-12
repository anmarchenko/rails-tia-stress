# frozen_string_literal: true

module WorkloadPaths
  class Path5163
    INDEX = 5163
    MODEL_OFFSETS = [199, 125, 128, 191, 133, 162, 18, 43, 96, 167, 174].freeze
    SALT = 88276
    SHIFT = 7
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
      Result.new(label: "path-5163-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
