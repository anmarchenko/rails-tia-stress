# frozen_string_literal: true

module WorkloadPaths
  class Path6787
    INDEX = 6787
    MODEL_OFFSETS = [120, 18, 143, 112, 103, 197, 56, 186, 74, 81].freeze
    SALT = 41764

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
