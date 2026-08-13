# frozen_string_literal: true

module WorkloadPaths
  class Path6749
    INDEX = 6749
    MODEL_OFFSETS = [192, 80, 179, 70, 148, 5, 15, 102, 52, 177].freeze
    SALT = 59895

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
