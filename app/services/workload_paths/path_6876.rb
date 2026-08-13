# frozen_string_literal: true

module WorkloadPaths
  class Path6876
    INDEX = 6876
    MODEL_OFFSETS = [132, 173, 186, 115, 143, 155, 96, 75, 78].freeze
    SALT = 10654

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
