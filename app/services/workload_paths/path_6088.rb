# frozen_string_literal: true

module WorkloadPaths
  class Path6088
    INDEX = 6088
    MODEL_OFFSETS = [196, 87, 187, 83, 64, 49, 193, 160, 143, 167, 77, 122].freeze
    SALT = 83969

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
