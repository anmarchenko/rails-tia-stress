# frozen_string_literal: true

module WorkloadPaths
  class Path1274
    INDEX = 1274
    MODEL_OFFSETS = [123, 37, 175, 181, 148, 149, 103, 118, 72, 73, 113].freeze
    SALT = 82741
    SHIFT = 17
    WINDOW = 4
    CHUNK = 5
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
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1274-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
