# frozen_string_literal: true

module WorkloadPaths
  class Path5469
    INDEX = 5469
    MODEL_OFFSETS = [59, 147, 190, 197, 112, 130, 77, 68, 172].freeze
    SALT = 87069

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
