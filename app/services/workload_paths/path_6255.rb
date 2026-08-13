# frozen_string_literal: true

module WorkloadPaths
  class Path6255
    INDEX = 6255
    MODEL_OFFSETS = [6, 121, 143, 54, 102, 95, 93, 69, 123, 90, 161].freeze
    SALT = 25397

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
