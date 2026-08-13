# frozen_string_literal: true

module WorkloadPaths
  class Path6609
    INDEX = 6609
    MODEL_OFFSETS = [101, 156, 167, 13, 150, 30, 40, 142, 8].freeze
    SALT = 26115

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
