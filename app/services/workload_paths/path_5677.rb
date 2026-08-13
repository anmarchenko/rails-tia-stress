# frozen_string_literal: true

module WorkloadPaths
  class Path5677
    INDEX = 5677
    MODEL_OFFSETS = [177, 11, 59, 15, 58, 27, 76, 150, 175, 8, 65].freeze
    SALT = 11417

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
