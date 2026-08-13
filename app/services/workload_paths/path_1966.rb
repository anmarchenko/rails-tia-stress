# frozen_string_literal: true

module WorkloadPaths
  class Path1966
    INDEX = 1966
    MODEL_OFFSETS = [144, 78, 165, 3].freeze
    SALT = 39180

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
