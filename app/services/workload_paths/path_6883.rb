# frozen_string_literal: true

module WorkloadPaths
  class Path6883
    INDEX = 6883
    MODEL_OFFSETS = [69, 82, 63, 173, 168, 166, 36, 98, 140, 76].freeze
    SALT = 10361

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
