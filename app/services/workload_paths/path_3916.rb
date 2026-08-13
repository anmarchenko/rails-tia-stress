# frozen_string_literal: true

module WorkloadPaths
  class Path3916
    INDEX = 3916
    MODEL_OFFSETS = [56, 173, 187, 170, 115, 34, 172, 139, 198, 164, 17].freeze
    SALT = 56719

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
