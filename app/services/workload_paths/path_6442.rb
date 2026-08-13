# frozen_string_literal: true

module WorkloadPaths
  class Path6442
    INDEX = 6442
    MODEL_OFFSETS = [16, 67, 145, 130, 155, 161, 184, 179, 41, 32].freeze
    SALT = 37039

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
