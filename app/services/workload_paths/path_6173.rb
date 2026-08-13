# frozen_string_literal: true

module WorkloadPaths
  class Path6173
    INDEX = 6173
    MODEL_OFFSETS = [181, 103, 10, 83, 167, 142, 172, 22, 4, 149, 125].freeze
    SALT = 73818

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
