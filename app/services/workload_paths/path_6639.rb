# frozen_string_literal: true

module WorkloadPaths
  class Path6639
    INDEX = 6639
    MODEL_OFFSETS = [138, 157, 38, 75, 143, 9, 103, 146, 164, 60, 188, 71].freeze
    SALT = 67726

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
