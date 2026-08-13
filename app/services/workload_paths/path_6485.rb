# frozen_string_literal: true

module WorkloadPaths
  class Path6485
    INDEX = 6485
    MODEL_OFFSETS = [9, 136, 91, 87, 81, 115, 139, 29, 23, 84, 80].freeze
    SALT = 47329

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
