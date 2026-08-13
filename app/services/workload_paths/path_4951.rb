# frozen_string_literal: true

module WorkloadPaths
  class Path4951
    INDEX = 4951
    MODEL_OFFSETS = [113, 50, 24, 78, 147, 150, 107, 44, 57, 87].freeze
    SALT = 86849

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
