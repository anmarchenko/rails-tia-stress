# frozen_string_literal: true

module WorkloadPaths
  class Path6129
    INDEX = 6129
    MODEL_OFFSETS = [25, 70, 47, 128, 77, 59, 89, 18, 122, 71].freeze
    SALT = 62917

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
