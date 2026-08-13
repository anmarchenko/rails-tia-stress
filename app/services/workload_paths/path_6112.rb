# frozen_string_literal: true

module WorkloadPaths
  class Path6112
    INDEX = 6112
    MODEL_OFFSETS = [98, 25, 155, 88, 12, 194, 74, 111, 188].freeze
    SALT = 50261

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
