# frozen_string_literal: true

module WorkloadPaths
  class Path6041
    INDEX = 6041
    MODEL_OFFSETS = [114, 68, 11, 162, 40, 12, 163, 178, 63, 111].freeze
    SALT = 46716
    SHIFT = 8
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
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6041-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
