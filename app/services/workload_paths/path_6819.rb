# frozen_string_literal: true

module WorkloadPaths
  class Path6819
    INDEX = 6819
    MODEL_OFFSETS = [93, 18, 6, 39].freeze
    SALT = 95521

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
