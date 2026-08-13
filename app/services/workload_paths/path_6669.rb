# frozen_string_literal: true

module WorkloadPaths
  class Path6669
    INDEX = 6669
    MODEL_OFFSETS = [69, 164, 68, 158, 192, 82, 155, 27, 14, 93, 163].freeze
    SALT = 78730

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
