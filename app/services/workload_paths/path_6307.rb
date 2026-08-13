# frozen_string_literal: true

module WorkloadPaths
  class Path6307
    INDEX = 6307
    MODEL_OFFSETS = [106, 91, 130, 43, 64, 17, 137, 131, 59, 191].freeze
    SALT = 69821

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
