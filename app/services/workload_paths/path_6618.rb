# frozen_string_literal: true

module WorkloadPaths
  class Path6618
    INDEX = 6618
    MODEL_OFFSETS = [118, 17, 13, 3, 26, 46, 67, 122].freeze
    SALT = 70094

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
