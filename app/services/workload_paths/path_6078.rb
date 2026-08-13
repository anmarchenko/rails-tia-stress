# frozen_string_literal: true

module WorkloadPaths
  class Path6078
    INDEX = 6078
    MODEL_OFFSETS = [56, 38, 77, 63, 134, 31, 79, 186].freeze
    SALT = 25163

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
