# frozen_string_literal: true

module WorkloadPaths
  class Path4729
    INDEX = 4729
    MODEL_OFFSETS = [30, 155, 122, 196, 88, 7, 70, 128, 169].freeze
    SALT = 10655
    SHIFT = 3
    WINDOW = 4
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4729-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
