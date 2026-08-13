# frozen_string_literal: true

module WorkloadPaths
  class Path4961
    INDEX = 4961
    MODEL_OFFSETS = [148, 11, 160, 75, 177, 95, 174, 139, 157].freeze
    SALT = 23237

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
