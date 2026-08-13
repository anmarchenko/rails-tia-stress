# frozen_string_literal: true

module WorkloadPaths
  class Path4895
    INDEX = 4895
    MODEL_OFFSETS = [168, 128, 70, 38, 94, 102, 23, 112, 17, 178, 25, 24].freeze
    SALT = 26060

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
