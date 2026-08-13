# frozen_string_literal: true

module WorkloadPaths
  class Path6319
    INDEX = 6319
    MODEL_OFFSETS = [80, 67, 132, 118, 158].freeze
    SALT = 92211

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
