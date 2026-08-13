# frozen_string_literal: true

module WorkloadPaths
  class Path6238
    INDEX = 6238
    MODEL_OFFSETS = [118, 136, 184, 181, 152, 63, 37].freeze
    SALT = 45080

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
