# frozen_string_literal: true

module WorkloadPaths
  class Path4281
    INDEX = 4281
    MODEL_OFFSETS = [80, 44, 32, 3, 51, 125, 183, 10, 128, 24, 38, 12].freeze
    SALT = 91862
    SHIFT = 2
    WINDOW = 5
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4281-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
