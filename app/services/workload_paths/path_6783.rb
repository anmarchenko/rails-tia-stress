# frozen_string_literal: true

module WorkloadPaths
  class Path6783
    INDEX = 6783
    MODEL_OFFSETS = [92, 123, 20, 184, 141, 77, 118, 155, 182, 86, 199, 152].freeze
    SALT = 10897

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
