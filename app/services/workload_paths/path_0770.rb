# frozen_string_literal: true

module WorkloadPaths
  class Path0770
    INDEX = 770
    MODEL_OFFSETS = [85, 30, 89, 14, 169, 31, 73, 39].freeze
    SALT = 58715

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
