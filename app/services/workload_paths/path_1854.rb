# frozen_string_literal: true

module WorkloadPaths
  class Path1854
    INDEX = 1854
    MODEL_OFFSETS = [36, 53, 43, 84, 9, 6, 177, 76, 94, 70].freeze
    SALT = 53650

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
