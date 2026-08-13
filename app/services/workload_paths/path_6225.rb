# frozen_string_literal: true

module WorkloadPaths
  class Path6225
    INDEX = 6225
    MODEL_OFFSETS = [17, 156, 171, 78, 0, 37, 32, 13, 174, 97, 124, 24].freeze
    SALT = 96534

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
