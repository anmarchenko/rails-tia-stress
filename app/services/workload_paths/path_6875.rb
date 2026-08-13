# frozen_string_literal: true

module WorkloadPaths
  class Path6875
    INDEX = 6875
    MODEL_OFFSETS = [74, 56, 55, 125, 158, 137, 19, 87, 48].freeze
    SALT = 55345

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
