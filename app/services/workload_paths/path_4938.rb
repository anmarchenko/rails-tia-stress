# frozen_string_literal: true

module WorkloadPaths
  class Path4938
    INDEX = 4938
    MODEL_OFFSETS = [71, 124, 185, 98, 70, 26, 139, 73, 33, 137, 62].freeze
    SALT = 15103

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
