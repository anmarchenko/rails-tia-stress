# frozen_string_literal: true

module WorkloadPaths
  class Path6136
    INDEX = 6136
    MODEL_OFFSETS = [160, 79, 120, 135, 185, 148].freeze
    SALT = 25513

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
