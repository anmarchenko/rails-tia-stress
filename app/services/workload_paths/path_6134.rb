# frozen_string_literal: true

module WorkloadPaths
  class Path6134
    INDEX = 6134
    MODEL_OFFSETS = [155, 73, 133, 187, 184].freeze
    SALT = 29382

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
