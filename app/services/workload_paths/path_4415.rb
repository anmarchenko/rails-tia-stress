# frozen_string_literal: true

module WorkloadPaths
  class Path4415
    INDEX = 4415
    MODEL_OFFSETS = [180, 169, 136, 66, 172, 121, 22, 4, 14, 50].freeze
    SALT = 43585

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
