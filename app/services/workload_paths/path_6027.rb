# frozen_string_literal: true

module WorkloadPaths
  class Path6027
    INDEX = 6027
    MODEL_OFFSETS = [118, 109, 26, 62, 114, 64, 3, 40, 154].freeze
    SALT = 35216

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
