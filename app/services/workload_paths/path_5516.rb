# frozen_string_literal: true

module WorkloadPaths
  class Path5516
    INDEX = 5516
    MODEL_OFFSETS = [115, 61, 113, 90, 126, 76, 142, 161, 64, 117, 67, 188].freeze
    SALT = 81544

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
