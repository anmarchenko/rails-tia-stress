# frozen_string_literal: true

module WorkloadPaths
  class Path6476
    INDEX = 6476
    MODEL_OFFSETS = [198, 3, 58, 122, 121, 75, 155, 163, 174, 196, 8, 186].freeze
    SALT = 46175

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
