# frozen_string_literal: true

module WorkloadPaths
  class Path3811
    INDEX = 3811
    MODEL_OFFSETS = [95, 15, 39, 16, 140, 139, 148, 10].freeze
    SALT = 49902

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
