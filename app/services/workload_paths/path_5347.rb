# frozen_string_literal: true

module WorkloadPaths
  class Path5347
    INDEX = 5347
    MODEL_OFFSETS = [51, 146, 158, 59, 122, 14, 123, 153, 174, 168, 25].freeze
    SALT = 66140
    SHIFT = 7
    WINDOW = 4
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
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5347-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
