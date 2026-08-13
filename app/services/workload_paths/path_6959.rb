# frozen_string_literal: true

module WorkloadPaths
  class Path6959
    INDEX = 6959
    MODEL_OFFSETS = [54, 38, 91, 151, 180, 61, 71, 158].freeze
    SALT = 37099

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
