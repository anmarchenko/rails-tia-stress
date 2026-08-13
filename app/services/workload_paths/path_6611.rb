# frozen_string_literal: true

module WorkloadPaths
  class Path6611
    INDEX = 6611
    MODEL_OFFSETS = [146, 132, 75, 32, 10, 120, 93, 28, 27, 169].freeze
    SALT = 21867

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
