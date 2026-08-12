# frozen_string_literal: true

module WorkloadPaths
  class Path0269
    INDEX = 269
    MODEL_OFFSETS = [64, 119, 127, 22, 190, 68, 197, 8, 126, 123, 82].freeze
    SALT = 22091
    SHIFT = 5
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
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-0269-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
