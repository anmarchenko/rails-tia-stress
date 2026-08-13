# frozen_string_literal: true

module WorkloadPaths
  class Path0616
    INDEX = 616
    MODEL_OFFSETS = [190, 15, 91, 57, 128, 109].freeze
    SALT = 53658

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
